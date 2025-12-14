# Composer Template: Deployment Tasks

## Context Files
Reference these agent outputs for deployment:
- `outputs/agent_9_deployment.md` - Deployment procedures and runbooks
- `outputs/agent_5_architecture.md` - Infrastructure and hosting
- `outputs/agent_10_operations.md` - Monitoring and operations setup

## Deployment Task

Execute deployment tasks from `outputs/agent_9_deployment.md` following these specifications:

### 1. Pre-Deployment Checklist
- Review checklist from `outputs/agent_9_deployment.md`
- Verify all tests passing
- Check code review completed
- Confirm security scan passed
- Validate configuration

### 2. Environment Configuration
- Set up environments per `outputs/agent_9_deployment.md`
- Configure environment variables
- Set up secrets management
- Configure feature flags
- Validate configuration

### 3. Database Migrations
- Run migrations per `outputs/agent_9_deployment.md`
- Test migrations on staging
- Verify rollback procedures
- Backup database before deployment

### 4. Deployment Execution
- Follow deployment procedures from `outputs/agent_9_deployment.md`
- Execute deployment scripts
- Monitor deployment process
- Verify deployment success

### 5. Post-Deployment Verification
- Run smoke tests
- Check health endpoints
- Verify functionality
- Monitor for errors
- Check performance metrics

### 6. Operations Setup
- Configure monitoring per `outputs/agent_10_operations.md`
- Set up logging
- Configure alerts
- Set up backups
- Document procedures

## Deployment Steps

1. **Pre-Deployment**
   - Complete pre-deployment checklist
   - Prepare deployment scripts
   - Notify team

2. **Deploy to Staging**
   - Deploy application
   - Run smoke tests
   - Verify functionality

3. **Deploy to Production**
   - Execute production deployment
   - Monitor closely
   - Verify success

4. **Post-Deployment**
   - Run verification tests
   - Monitor metrics
   - Check logs
   - Document any issues

5. **Operations**
   - Set up monitoring
   - Configure alerts
   - Document runbooks

## Example Usage

```
Deploy the solution following outputs/agent_9_deployment.md:
1. Complete pre-deployment checklist
2. Configure production environment per outputs/agent_5_architecture.md
3. Run database migrations
4. Deploy application using blue-green deployment
5. Set up monitoring per outputs/agent_10_operations.md
```

## Notes
- Always follow deployment procedures exactly
- Test on staging first
- Have rollback plan ready
- Monitor during and after deployment
- Document any issues or changes

